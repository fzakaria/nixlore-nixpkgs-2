From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: screenshots are darker when selecting the area
Date: Wed, 21 Oct 2020 11:30:40 +0000
Message-ID: <100434.c713503118@nixpkgs.nixlore.dev>
In-Reply-To: <100434@nixpkgs.nixlore.dev>
References: <100434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100434#issuecomment-713503118
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the dark space is the selection that is not removed quickly enough, so it is a timing issue. You can even see the border in the screenshot!

![Screenshot from 2020-10-21 13-33-11](https://user-images.githubusercontent.com/91113/96714232-21585980-13a2-11eb-9673-e61dd43b629e.png)

@worldofpeace can you reproduce it? don't happen always, but in 3 of 5 cases...

this is a blocker for me since my work involves taking screenshots a lot. i don't want it to block the release, but it has higher priority than the other issues i reported

still happens in latest 20.09beta1322.ba2ec4867d7
