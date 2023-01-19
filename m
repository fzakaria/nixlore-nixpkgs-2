From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeSetupHook: make "name" argument mandatory
Date: Thu, 19 Jan 2023 11:14:03 +0000
Message-ID: <211424.c1396814529@nixpkgs.nixlore.dev>
In-Reply-To: <211424@nixpkgs.nixlore.dev>
References: <211424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211424#issuecomment-1396814529
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this function quite a bit outside Nixpkgs and I image others do as well. Changes can happen but I think this is a prominent function and therefore that a deprecation of the old behavior (using a trace) during one NixOS release should be done before forcing the new behavior. 

Other than that, yes definitely!
