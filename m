From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Sun, 02 Oct 2022 12:25:20 +0000
Message-ID: <99280.c1264631326@nixpkgs.nixlore.dev>
In-Reply-To: <99280@nixpkgs.nixlore.dev>
References: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1264631326
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two reasons:

1. I don't have a darwin ARM machine so I didn't have a way to test this myself.

2. Components in google-cloud-sdk have an `architecture` field that can specify `arm`, but it's unclear whether this is `aarch64` or any other kind of ARM architecture, so I didn't really know what the right mapping was, and preferred not to make a decision.

You're welcome to try it out and make a PR tho :-] If you do and need help figuring things out don't hesitate to reach out.
