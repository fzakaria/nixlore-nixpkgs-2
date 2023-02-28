From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Acme kills system build if it needs to renew certs and then refuses to renew with onlySSL option.
Date: Tue, 28 Feb 2023 13:21:08 +0000
Message-ID: <215124.c1448171446@nixpkgs.nixlore.dev>
In-Reply-To: <215124@nixpkgs.nixlore.dev>
References: <215124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215124#issuecomment-1448171446
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you asked...
Before removing onlySSL I just get stuff like:

```
Feb 28 13:00:48 sinistra systemd[1]: Dependency failed for Renew ACME certificate for dev.jolharg.com.
Feb 28 13:00:48 sinistra systemd[1]: acme-dev.jolharg.com.service: Job acme-dev.jolharg.com.service/start failed with result 'dependency'.
```
