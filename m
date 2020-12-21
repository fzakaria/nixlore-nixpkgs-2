From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: init at 2.1.36
Date: Mon, 21 Dec 2020 09:02:13 +0000
Message-ID: <106638.c748858337@nixpkgs.nixlore.dev>
In-Reply-To: <106638@nixpkgs.nixlore.dev>
References: <106638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106638#issuecomment-748858337
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it works in XWayland and there's an easy way to force that via a wrapper, I could at least do that.

Since this already tripped up two people, I think we should add the wrapper. Clearing the environment seemed to work, do you know which variables were at fault? If not, @kisik21 could you try to find out?

@Profpatsch I tend to agree with @Atemu that we don't need to explicitly migrate people. They can opt-in to anki-bin, and then they will notice once the package is no longer available. Having to replace `anki-bin` with `anki` again seems reasonable to me. At least that way they'll be aware of it too. What do you think?
