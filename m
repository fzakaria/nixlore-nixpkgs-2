From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Fri, 22 Jul 2022 14:25:17 +0000
Message-ID: <181963.c1192629747@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#issuecomment-1192629747
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does not. It also works with spaces.

Are you sure? I made a quick test for this, and the spaces does not work as intended (EOS at the end caused the error).
`man bash` does not say that `<<-` (here-document starting mark variant) works with spaces, it only says it works with tabs.

You can just throw away the readability of the bash script by deleting the indent and use `<<` mark. It seems the only solution for me as long as we use here-document.
