From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: add harfbuzz to fhsenv
Date: Tue, 25 Aug 2020 19:41:46 +0000
Message-ID: <96245.r474796314@nixpkgs.nixlore.dev>
In-Reply-To: <96245@nixpkgs.nixlore.dev>
References: <96245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96245#pullrequestreview-474796314
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

pango propagates harfbuzz, so there shouldn't be any increase in closure size. But I'm sure the buildFHSUserEnv will need it to be explicitly mentioned for it to appear in the FHS env.

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
