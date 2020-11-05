From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.tz is incompatible with new tzdata format
Date: Thu, 05 Nov 2020 16:32:54 +0000
Message-ID: <102937.c722489532@nixpkgs.nixlore.dev>
In-Reply-To: <102937@nixpkgs.nixlore.dev>
References: <102937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102937#issuecomment-722489532
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ExpectedButGot Nothing "2013-10-27 01:00:00" "2013-10-27 02:00:00"

Apparently, there were similar assumptions in the test code. File issue upstream and disable tests in the meantime?
