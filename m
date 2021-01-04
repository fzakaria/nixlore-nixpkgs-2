From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix dwarf-therapist build on OS X
Date: Mon, 04 Jan 2021 06:35:47 +0000
Message-ID: <108371.c753787140@nixpkgs.nixlore.dev>
In-Reply-To: <108371@nixpkgs.nixlore.dev>
References: <108371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108371#issuecomment-753787140
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next struggle is how to get Dwarf Therapist to detect our patched memory layout on OS X... it doesn't seem to be searching $(pwd)/share. Leaving this as a draft for now.
