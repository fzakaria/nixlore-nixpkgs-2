From: "johnjameswhitman" <johnjameswhitman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPatches: ath driver: allow setting regulatory domain
Date: Sat, 17 Apr 2021 14:42:35 +0000
Message-ID: <108725.c821833326@nixpkgs.nixlore.dev>
In-Reply-To: <108725@nixpkgs.nixlore.dev>
References: <108725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108725#issuecomment-821833326
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch just wanted to say **thank you** for pulling in this patch. I spent about a week trying to track down why the ath10k card in a router I'm setting up wouldn't allow an AP on 5GHz despite setting the `regdomain`. I was about to try making my own patch and then saw you already got to it. This made the difference between getting 50-60mb/s on the 2.4GHz band to 700mb/s on 5GHz.
