From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam segfaults on specific hardware (though it works under Fedora)
Date: Mon, 21 Sep 2020 07:29:44 +0000
Message-ID: <98362.c695950271@nixpkgs.nixlore.dev>
In-Reply-To: <98362@nixpkgs.nixlore.dev>
References: <98362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98362#issuecomment-695950271
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

according to https://www.ibm.com/support/pages/x-error-failed-request-badwindow-invalid-window-parameter, you could try setting `LC_ALL=C` before launching. But I'm not actually sure.
