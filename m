From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Sun, 24 Jan 2021 10:54:45 +0000
Message-ID: <109477.c766327672@nixpkgs.nixlore.dev>
In-Reply-To: <109477@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#issuecomment-766327672
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PeterZainzinger Huh... going to try, but I don't think this PR is the cause of this issue. If we did the same just by updating how master is current is it would have the same issue.

The fault of this problem is that Flutter or Dart is not shipping with all the dependencies needed to build anymore, so we probably need some changes in how Flutter is packaged.
