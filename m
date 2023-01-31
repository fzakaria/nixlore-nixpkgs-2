From: "stevecheckoway" <stevecheckoway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby's mkmf produces Makefiles with incorrect paths
Date: Tue, 31 Jan 2023 20:39:32 +0000
Message-ID: <177130.c1411038056@nixpkgs.nixlore.dev>
In-Reply-To: <177130@nixpkgs.nixlore.dev>
References: <177130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177130#issuecomment-1411038056
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viraptor I believe the paths come from the base Ruby version. Perhaps that's set on macOS but not on Linux for some reason. I didn't dig into why they're different, but #213841 should hopefully take care of the problem.
