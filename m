From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_2.cudatoolkit: init at 12.2.0
Date: Thu, 29 Jun 2023 15:53:05 +0000
Message-ID: <240457.c1613449703@nixpkgs.nixlore.dev>
In-Reply-To: <240457@nixpkgs.nixlore.dev>
References: <240457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240457#issuecomment-1613449703
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Dessix we stage the manifests because this way we can use their contents in nix evaluation, without the "Import-From-Derivation" feature

> Without the newline, the EditorConfig test gate failed

Oh, OK, let's just keep it

> As for the hash failures on manifest-referenced content, I have no idea.

Let's wait for upstream to comment
