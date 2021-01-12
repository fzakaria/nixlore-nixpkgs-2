From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk8: 8u261 -> 8u271
Date: Tue, 12 Jan 2021 00:16:09 +0000
Message-ID: <109055.c758305915@nixpkgs.nixlore.dev>
In-Reply-To: <109055@nixpkgs.nixlore.dev>
References: <109055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109055#issuecomment-758305915
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, outdated version cannot be found on the internet, so it's basically unusable if you haven't installed it already.

Old versions are actually still available at https://www.oracle.com/java/technologies/javase/javase8u211-later-archive-downloads.html but their use is highly discouraged by upstream, because "u" version bumps typically include security patches. For example, 8u261 is affected by most of the CVEs in this table: https://www.oracle.com/security-alerts/cpuoct2020.html#AppendixJAVA
