From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions: updates and new packages
Date: Thu, 03 Feb 2022 05:17:32 +0000
Message-ID: <157935.c1028611808@nixpkgs.nixlore.dev>
In-Reply-To: <157935@nixpkgs.nixlore.dev>
References: <157935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157935#issuecomment-1028611808
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also can we _please_ do something to make this less manual? Having a list of all this metadata would be a start - probably 99% of the extensions have an identical definition structure, others could be appended in a nix file manually. Having this, we could make scripts that automate updating all of this in a git-friendly way.
> 
> Happy to start implementing this if it sounds like a good idea.

Long term, I would like to do something similar to the vimPlugins ecosystem

just have a manifest, and it's able to fetch the latest, determine the correct sha's. Then render a generated output. We can then apply an overrides overlay to modify the packages as need to make them nix friendly.
