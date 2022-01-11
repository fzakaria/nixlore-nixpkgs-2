From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder: 1.2.0 -> 1.2.1
Date: Tue, 11 Jan 2022 15:54:25 +0000
Message-ID: <154476.r849388997@nixpkgs.nixlore.dev>
In-Reply-To: <154476@nixpkgs.nixlore.dev>
References: <154476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154476#pullrequestreview-849388997
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can drop `docbook_xml_dtd_412` and co. from dependencies. Not sure if the zstd support needs `tar` compiled with support for it or something.
