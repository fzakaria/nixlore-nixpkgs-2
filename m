From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Sat, 19 Jun 2021 13:55:48 +0000
Message-ID: <108063.c864409753@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-864409753
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked at it again.

This is how it looks on mobile (Android Phone, Firefox Klar):

![signal-2021-06-19-150917](https://user-images.githubusercontent.com/91113/122644159-25e13780-d114-11eb-83a1-4a796ba0a64d.png)

can't even toggle the menu

This is how it looks on desktop (Chromium 91):

![Screenshot from 2021-06-19 15-33-20](https://user-images.githubusercontent.com/91113/122644194-4f01c800-d114-11eb-802c-02731f84913c.png)

Can you make the menu not like an overlay that is over the text, but a grid layout, so you can see both?

See how https://doc.rust-lang.org/book/ reacts when you make the window small.

When i click on a topic in the menu, the complete page reloads. I have to scroll down the menu again... (again, mdBook don't has this issue)

The active page should be highlighted in the menu.

Can you make the dark theme a dark grey instead of complete black? It hurts my eyes. See the coal theme of rust manual.

It seem what you build is a mdBook clone, in C. So when we decide to build a new tool, it shouldn't be worse than existing tools we could just use.

---

content issues:

**Languages and frameworks** in menu messed up (how to describe this)

![Screenshot from 2021-06-19 16-01-36](https://user-images.githubusercontent.com/91113/122644865-a5243a80-d117-11eb-9fad-879b5f9463a4.png)
