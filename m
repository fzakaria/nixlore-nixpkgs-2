From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black: Disable failing tests on Darwin
Date: Wed, 21 Jul 2021 07:55:57 +0000
Message-ID: <130785.c883974733@nixpkgs.nixlore.dev>
In-Reply-To: <130785@nixpkgs.nixlore.dev>
References: <130785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130785#issuecomment-883974733
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No objection to disabling the tests. Just wondering if we should at least attach the full log here and some information about the darwin system(s) on which the tests fail, if possible.

Previously some test input files were being ignored by black and not formatted as a result. The second error reminds me of this because of the single and double quotes mismatch in the diff.
