From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add systemd hardening directives
Date: Fri, 22 Dec 2023 20:29:48 +0000
Message-ID: <255227.c1868049785@nixpkgs.nixlore.dev>
In-Reply-To: <255227@nixpkgs.nixlore.dev>
References: <255227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255227#issuecomment-1868049785
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result with `systemd-analyze security postfix`:
```
→ Overall exposure level for postfix.service: 6.1 MEDIUM 😐
```
