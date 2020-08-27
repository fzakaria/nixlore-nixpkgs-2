From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.spotipy: fix build
Date: Thu, 27 Aug 2020 21:52:42 +0000
Message-ID: <96489.c682209825@nixpkgs.nixlore.dev>
In-Reply-To: <96489@nixpkgs.nixlore.dev>
References: <96489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96489#issuecomment-682209825
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks. the existing package did not run tests either, i only fix the build. tests cannot be run because they are deleted by `pythonRemoveTestsDir`. i have added `pythonImportsCheck` and it passes
