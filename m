From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: rectify meta.license
Date: Sat, 23 Jan 2021 16:45:07 +0000
Message-ID: <110539.c766137283@nixpkgs.nixlore.dev>
In-Reply-To: <110539@nixpkgs.nixlore.dev>
References: <110539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110539#issuecomment-766137283
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I respectfully disagree because my understanding of the rules when it comes to combined works in this context is that you can link (for some definition of link) a library under LGPL (respectively classpath exception'd) with a program, and that program is allowed to be anything while the library stays protected. In fact that's the reason the LGPL exists as opposed to the GPL. So different pieces of a project can be covered by different copyleft and non-copyleft licenses.

Not authoritative source, but AFAIK linking GPL with LGPL turns everything in GPL: https://softwareengineering.stackexchange.com/a/342158

> And to me it seems like the GPL'd pieces of the project (which I enumerated in the doc) are properly isolated from the rest of the project enough so that the combined work does not need to be GPL'd thanks to the linking exceptions.

Huh... Ok, this kinda makes sense. Traditionally GPL code would infect LGPL code, but since the GPL part have the linking exception maybe this isn't true. I still think that LGPL parts would needs to be licensed as a GPL with linking exception, but maybe I am reading it too much.
