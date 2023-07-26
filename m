From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: remove PrivateTmp for netdata-ipc
Date: Wed, 26 Jul 2023 16:12:51 +0000
Message-ID: <245538.c1652121852@nixpkgs.nixlore.dev>
In-Reply-To: <245538@nixpkgs.nixlore.dev>
References: <245538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245538#issuecomment-1652121852
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius I just discovered that we did have a patch to change the socket path, but it was [removed](https://github.com/NixOS/nixpkgs/pull/244423/files#diff-9b159fac24c325a98758ba3f1f54178b06e03689e6a3179526f54e491d670d56L56) when updating to v1.41.0. (probably because it's no longer compatible due to the addition of env var?) Should I fix the old patch, or make use of the env var (by modifying systemd service config and creating a wrapper for netdatacli)?

You just need to make use of the environment variable, yes.
