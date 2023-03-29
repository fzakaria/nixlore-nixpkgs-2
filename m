From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to use the nix node SDK for pulumi ?
Date: Wed, 29 Mar 2023 12:36:14 +0000
Message-ID: <218815.c1488522110@nixpkgs.nixlore.dev>
In-Reply-To: <218815@nixpkgs.nixlore.dev>
References: <218815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218815#issuecomment-1488522110
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually am looking into it and I misunderstood how it worked. I was looking at this and wondered why the hell the javascript SDK was in go when in fact its a "language provider". This page was helpful https://www.pulumi.com/docs/intro/concepts/how-pulumi-works/. Installing `@pulumi/pulumi` via npm (or node2nix for the full nix experience) fixed it. so all is good, it just was a misunderstanding on how it's supposed to work (since I dont really use pulumi, just helping friends) and I am not familiar with npm much (though a lot more now).
