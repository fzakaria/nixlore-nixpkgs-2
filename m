From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/workflows/update-terraform-providers.yml: init
Date: Tue, 04 Jan 2022 10:52:49 +0000
Message-ID: <153416.c1004707681@nixpkgs.nixlore.dev>
In-Reply-To: <153416@nixpkgs.nixlore.dev>
References: <153416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153416#issuecomment-1004707681
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you look into @ryantm's updater bot? 

Yes. We'd need to either teach it about the terraform registry or set it to run the script on a timer. That it isn't already being used to update the node and vim package sets makes me think that it's not simple to do.

> Automation is key to scale but we also have to be careful not to introduce too many update methods.

I think the bus factor of anything that is important to the NixOS org that is outside of this repo is a vastly bigger concern than any number of updaters that are in this repo.
