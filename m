From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: install literate files
Date: Sun, 31 May 2020 11:30:57 +0000
Message-ID: <89245.c636458561@nixpkgs.nixlore.dev>
In-Reply-To: <89245@nixpkgs.nixlore.dev>
References: <89245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89245#issuecomment-636458561
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be better to manually list the different extensions for literate agda files (`.lagda.org`, `.lagda.md`, and `.lagda.rst`) rather than using `.lagda.*`?

How about having an option for a list of extension to search for, and append that to a conservative whitelist? As example value, you can then give `.lagda.*`.
