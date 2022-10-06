From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 06 Oct 2022 11:13:06 +0000
Message-ID: <192285.c1269833854@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1269833854
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Tests pass
> 
>     * Sandboxing of the unit looks thorough
> 
>     * Configuration options -- looks extremely comprehensive
> 
>     * The test also seems to be a somewhat decent example of a minimal configuration, though I am not sure how much is required to make it production-ready
> 
>     * Frontends are packaged separately -- from what I remember, ability to replace frontends was one of the major features for Pleroma. It's cool that frontends are packaged separately, making it easier to package unofficial frontends.

A lot of people using Akkoma on NixOS appear to modify and extend upstream frontends through their own derivations.
 
> This makes me want to try deploying it, once it is merged. One small thing -- maybe it is a good idea to write a small piece for the [NixOS Manual's Configuration section](https://nixos.org/manual/nixos/unstable/index.html#ch-configuration)? Pleroma is in there, and it might be worth it to also mention Akkoma as a fork of Pleroma and a viable alternative.

I’ll consider it. Although the configuration option descriptions provide all the information required to set up the service itself, the database preparation and integration with a HTTP proxy might be interesting.
