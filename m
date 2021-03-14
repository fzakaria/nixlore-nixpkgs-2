From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: Pull in the mime-types database
Date: Sun, 14 Mar 2021 15:29:05 +0000
Message-ID: <113908.c798926977@nixpkgs.nixlore.dev>
In-Reply-To: <113908@nixpkgs.nixlore.dev>
References: <113908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113908#issuecomment-798926977
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By not having python3 override python3Minimal mime-types does not need to eval for python3Minimal, and so mime-types can stay as it is. Checking now whether nuke-refs removes too much. Do need a test for this.
