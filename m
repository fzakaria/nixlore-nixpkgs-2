From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 16.1.0 -> 17.0.1 (quarkus)
Date: Sun, 03 Apr 2022 20:22:14 +0000
Message-ID: <167036.c1086942058@nixpkgs.nixlore.dev>
In-Reply-To: <167036@nixpkgs.nixlore.dev>
References: <167036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167036#issuecomment-1086942058
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change should enable quite a bit of cleanup- I started working on a
version of the module with the `kc.sh start -h` options in addition to the
nixos specific options.

It was unclear to me from the quarkus upgrade guide whether the existing
plugins will continue to work, I haven't come along far enough to check.

I'm guessing you've made more progress- I'll keep going, but just ping me
for review, I'm eager to see what you're doing.

On Sun, Apr 3, 2022, 21:50 Kim Lindberger ***@***.***> wrote:

> I'm also working on packaging the quarkus version and was planning on
> making all the changes at once in the same commit. I'm pretty far along in
> the process - the tests are working. The admin console doesn't yet, though
> and I'm not sure why yet. Also, a lot of cleanup of the module is still
> needed, but the core functionality is there.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/167036#issuecomment-1086936669>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAHZ6CHTXPNJNF33NVVXDO3VDHZBFANCNFSM5SNFSPEA>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
