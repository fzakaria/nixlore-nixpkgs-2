From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: add updateScript
Date: Mon, 20 Sep 2021 12:55:28 +0000
Message-ID: <138547.c922901022@nixpkgs.nixlore.dev>
In-Reply-To: <138547@nixpkgs.nixlore.dev>
References: <138547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138547#issuecomment-922901022
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm As [GitHub API has ratelimits](https://docs.github.com/en/rest/overview/resources-in-the-rest-api#rate-limiting) per IP, requests likely should be authenticated with some credential. How should this be handled?

Update: Solution was to use `GITHUB_TOKEN`.
