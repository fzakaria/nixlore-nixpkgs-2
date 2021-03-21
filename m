From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.6.0
Date: Sun, 21 Mar 2021 21:44:45 +0000
Message-ID: <116697.c803665065@nixpkgs.nixlore.dev>
In-Reply-To: <116697@nixpkgs.nixlore.dev>
References: <116697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116697#issuecomment-803665065
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: ah, I see [JuliaLang/julia#37340](https://github.com/JuliaLang/julia/pull/37340)

I guess using replace string to https://github.com/JuliaLang/julia/blob/7d117dceb0f791e9ab9a7d5864e32809c3ce16c0/stdlib/LibCURL_jll/src/LibCURL_jll.jl#L26 path of ${curl.out}/lib will be fine.

Can you try it?
