From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Thu, 04 Mar 2021 21:55:14 +0000
Message-ID: <114881.c790972806@nixpkgs.nixlore.dev>
In-Reply-To: <114881@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#issuecomment-790972806
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien Thanks for checking! In a sense `giac` is the most annoying part, because the nofltk patch was not updated so we cannot run tests on fltk-less giac anymore (but [we](https://logs.nix.ci/?attempt_id=7421c5a6-2ff6-40b2-8ef9-adcfa3d3b091&key=nixos%2Fnixpkgs.114881) [can](https://logs.nix.ci/?attempt_id=0cdd0b16-d872-4359-b9c4-ce18831b2395&key=nixos%2Fnixpkgs.114881) on `giac-with-xcas`, which should be enough). I will look into updating the patch, which is why I replaced the fetchpatch by including the file itself.
