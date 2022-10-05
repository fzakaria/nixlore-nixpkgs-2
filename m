From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 05 Oct 2022 19:06:54 +0000
Message-ID: <192285.r1131912803@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#pullrequestreview-1131912803
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Tests pass
 - Sandboxing of the unit looks thorough
 - Configuration options -- looks extremely comprehensive
 - The test also seems to be a somewhat decent example of a minimal configuration, though I am not sure how much is required to make it production-ready
 - Frontends are packaged separately -- from what I remember, ability to replace frontends was one of the major features for Pleroma. It's cool that frontends are packaged separately, making it easier to package unofficial frontends.

This makes me want to try deploying it, once it is merged. One small thing -- maybe it is a good idea to write a small piece for the [NixOS Manual's Configuration section](https://nixos.org/manual/nixos/unstable/index.html#ch-configuration)? Pleroma is in there, and it might be worth it to also mention Akkoma as a fork of Pleroma and a viable alternative.

Reviewed-by: vikanezrimaya <vikanezrimaya@users.noreply.github.com>
