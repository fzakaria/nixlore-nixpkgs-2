From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase no longer builds on x86_64-darwin with zlib 1.2.12
Date: Thu, 07 Apr 2022 19:54:15 +0000
Message-ID: <167708.c1092143244@nixpkgs.nixlore.dev>
In-Reply-To: <167708@nixpkgs.nixlore.dev>
References: <167708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167708#issuecomment-1092143244
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the perspective of a dual darwin/linux user, the issue seems to be that insufficiently tested PRs keep getting merged to master, which repeatedly regress behavior on darwin and break unstable. I'm not sure how downgrading darwin to not even deserve a place on unstable will do anything to alleviate the deeper issue that the PRs aren't being tested enough in the first place.
