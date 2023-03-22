From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtbase: add patch to fix handling of variable fonts
Date: Wed, 22 Mar 2023 15:54:27 +0000
Message-ID: <222311.c1479832215@nixpkgs.nixlore.dev>
In-Reply-To: <222311@nixpkgs.nixlore.dev>
References: <222311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222311#issuecomment-1479832215
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And this issue only applies the patch to Qt6. Looking at Fedora they are applying this fix to Qt5: https://bugzilla.redhat.com/show_bug.cgi?id=2178389. I guess Qt5 will cause a massive rebuild though so should be a separate PR on staging.
