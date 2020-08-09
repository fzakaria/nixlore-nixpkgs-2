From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 09 Aug 2020 10:33:10 +0000
Message-ID: <94610.r463862305@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#pullrequestreview-463862305
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, I've committed the suggestions.

I'm a bit confused about the `grahamcofborg-eval` failure (`This PR does not cleanly list package outputs after merging.`), with the error message:

```
nix-env failed:
warning: ignoring the user-specified setting 'restrict-eval', because it is a restricted setting and you are not a trusted user
error: stack overflow (possible infinite recursion)
```

I'm not sure what in this change triggers this, or what I can do to resolve it so advice is appreciated.
