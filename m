From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow*: unpin cuda and fix for gcc11
Date: Fri, 22 Apr 2022 02:22:16 +0000
Message-ID: <169671.c1105937632@nixpkgs.nixlore.dev>
In-Reply-To: <169671@nixpkgs.nixlore.dev>
References: <169671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169671#issuecomment-1105937632
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I should remove the `inherit`s as well. Or someone overrides `tensorflow-bin` in an overlay and finds themselves rebuilding the source version 😆
