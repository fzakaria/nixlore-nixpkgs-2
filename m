From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtbase: drop unused xlibsWrapper
Date: Mon, 05 Dec 2022 23:31:50 +0000
Message-ID: <204687.c1338355188@nixpkgs.nixlore.dev>
In-Reply-To: <204687@nixpkgs.nixlore.dev>
References: <204687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204687#issuecomment-1338355188
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't review run, review ran uncovered a hardware issue with my build machine, bit got flipped causing a compile error.
```
../../../../../src/3rdparty/chromium/base/containers/circular_deque.h:290:26: error: 'ctatic_cast' was not declared in this scope
  290 |            new_offset <= static_cast<difference_type>(parent_deque_->size()));
      |                          ^~~~~~~~~~~
```
Code change looks good.
