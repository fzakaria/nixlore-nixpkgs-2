From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.7.6 -> 1.7.7
Date: Mon, 25 Apr 2022 18:25:38 +0000
Message-ID: <170294.r952282578@nixpkgs.nixlore.dev>
In-Reply-To: <170294@nixpkgs.nixlore.dev>
References: <170294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170294#pullrequestreview-952282578
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, looks like the patch has been [backported](https://github.com/fwupd/fwupd/pull/4451). Though, confusingly, it does not show the tag on the [commit](https://github.com/fwupd/fwupd/commit/785d020680401c2d932b626dcd9ef1a706ef8f55).

`passthru` needs to be updated on aarch64:

> AssertionError: fwupd package lists the following paths in passthru.filesInstalledToEtc that are not contained in /etc: {'fwupd/msr.conf'}
