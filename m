From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Sun, 12 Feb 2023 20:14:58 +0000
Message-ID: <140669.c1427122486@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#issuecomment-1427122486
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@farnoy the main problem recently was a lack of time, but I guess I'll try to get it done before 23.05! So far, the following things need to be done:

* [ ] Writing docs
* [ ] Resolving all review comments
* [ ] Merge in latest master
* [ ] Clean up switch-to-configuration.pl. In fact, I'm actually considering to move the nspawn-related logic out into its own program. That way we could reuse the logic for imperative containers and make it easier to deploy them.

I'll try to actually get these things ready during the next weeks and push the changes onto this branch.

However, if you'd like to try it out, feel free. I'm actually using this to run a bunch of services productively.
