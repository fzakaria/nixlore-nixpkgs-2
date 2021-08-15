From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.12.1 -> 0.13.1
Date: Sun, 15 Aug 2021 05:51:23 +0000
Message-ID: <133559.c898999820@nixpkgs.nixlore.dev>
In-Reply-To: <133559@nixpkgs.nixlore.dev>
References: <133559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133559#issuecomment-898999820
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I test this? I assume it does not work with sway?

```
$ /nix/store/izjp3kk30x9x34ixqa3gmn0593j1azcm-phosh-0.13.0/bin/phosh

(phoc:627973): phoc-wlroots-CRITICAL **: 07:50:14.125: [backend/session/logind.c:236] Failed to take control of session: Device or resource busy

(phoc:627973): phoc-wlroots-CRITICAL **: 07:50:14.127: [backend/session/direct.c:177] Could not get current tty number: Inappropriate ioctl for device

(phoc:627973): phoc-wlroots-CRITICAL **: 07:50:14.128: [backend/session/session.c:113] Failed to load session backend

(phoc:627973): phoc-wlroots-CRITICAL **: 07:50:14.128: [backend/backend.c:195] failed to start a session

(phoc:627973): phoc-wlroots-CRITICAL **: 07:50:14.128: [backend/backend.c:235] failed to start backend 'drm'

(phoc:627973): phoc-server-ERROR **: 07:50:14.128: Could not create backend
[1]    627973 trace trap (core dumped)  /nix/store/izjp3kk30x9x34ixqa3gmn0593j1azcm-phosh-0.13.0/bin/phosh
```
