From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writePSQLFile: init
Date: Wed, 14 Sep 2022 11:52:34 +0000
Message-ID: <191090.r1107332878@nixpkgs.nixlore.dev>
In-Reply-To: <191090@nixpkgs.nixlore.dev>
References: <191090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191090#pullrequestreview-1107332878
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Are there plans to use that helper function in nixpkgs itself?

Without actual usage, these types of functions tend to rot, so it's best to keep them out of nixpkgs. Otherwise, let's also add some usage of it to this PR.

Technically it looks valid
