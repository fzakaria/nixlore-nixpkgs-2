From: "thequux" <thequux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Sat, 06 Nov 2021 18:57:09 +0000
Message-ID: <124378.c962495155@nixpkgs.nixlore.dev>
In-Reply-To: <124378@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#issuecomment-962495155
X-GitHub-Login: thequux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the list of open review comments, it seems that they're all code style concerns. While keeping code quality high is important, I think that a bit of leniency on code style makes sense for this change; CockroachDB v20.1 will be deprecated before NixOS 21.11 gets released, and it would be best for the users who stay on stable to have a supported, if not maintained, version of CockroachDB available.
