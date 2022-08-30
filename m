From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix glibc locales on cross endian
Date: Tue, 30 Aug 2022 08:54:16 +0000
Message-ID: <188381.c1231368698@nixpkgs.nixlore.dev>
In-Reply-To: <188381@nixpkgs.nixlore.dev>
References: <188381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188381#issuecomment-1231368698
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi let me know what you think of this method. The drawback is that I couldn't use the `$TMPDIR` variable anymore in the localedef arguments.
