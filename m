From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] scalingo: init at 1.29.1
Date: Wed, 25 Oct 2023 10:17:19 +0000
Message-ID: <224858.c1778948818@nixpkgs.nixlore.dev>
In-Reply-To: <224858@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858#issuecomment-1778948818
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo Thanks for the feedback! Anything else that needs to be done for this package?

- removed the unnecessary `dists` binary in a `postInstall` hook
- moved the package to the new package location
- removed the `ldflags`
- updated your naming suggestions and typos in the description
