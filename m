From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken srcs
Date: Thu, 19 Nov 2020 23:14:53 +0000
Message-ID: <104048.c730696721@nixpkgs.nixlore.dev>
In-Reply-To: <104048@nixpkgs.nixlore.dev>
References: <104048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104048#issuecomment-730696721
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The broken hash comes from HybridReverb2 repo: https://github.com/jpcima/HybridReverb2/tree/v2.1.1/Thirdparty

Looks like they use their own JUCE fork and force pushed so the commit used by HR 2.1.1 has been garbage collected on GitHub.
