From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: omit build id
Date: Fri, 11 Dec 2020 12:42:55 +0000
Message-ID: <106648.r550064949@nixpkgs.nixlore.dev>
In-Reply-To: <106648@nixpkgs.nixlore.dev>
References: <106648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106648#pullrequestreview-550064949
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know what the makefile looks like, but the regex looks brittle. It would turn `--build-id=xxx` to `--build-id=none=xxx`. It there a way to detect that of fail in such cases ? Will gcc behave correctly with `--build-id=none=xxx` ?
