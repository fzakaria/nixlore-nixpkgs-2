From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsocket: init at 1.4.39
Date: Wed, 25 Jan 2023 12:39:50 +0000
Message-ID: <212339.c1403546487@nixpkgs.nixlore.dev>
In-Reply-To: <212339@nixpkgs.nixlore.dev>
References: <212339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212339#issuecomment-1403546487
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently I got confused when testing after removing `dontDisableStatic`. Restored `dontDisableStatic = true;`.

If static builds are a problem, I'll work on it later today (after my $dayjob). From looking at the build logs (and building locally), it looks like project strill tries to build statically even if it's disabled, and fails due to dependency problems.
