From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: 0.226 -> 0.237
Date: Sun, 21 Nov 2021 03:57:39 +0000
Message-ID: <146831.c974751233@nixpkgs.nixlore.dev>
In-Reply-To: <146831@nixpkgs.nixlore.dev>
References: <146831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146831#issuecomment-974751233
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS is still failing: http://ix.io/3FE2

Looks like it is related to Clang 7.0. Maybe we should use Clang 6.0 :thinking: ?

Edit: wait, let me try again. This may be a mistake from my part (my nixpkgs clone was dirty with a test I did to fix the previous issue with Clang 5.0).
