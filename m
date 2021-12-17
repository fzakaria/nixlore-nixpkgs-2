From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 21.12.1 -> 21.12.3
Date: Fri, 17 Dec 2021 02:48:04 +0000
Message-ID: <150970.r834792064@nixpkgs.nixlore.dev>
In-Reply-To: <150970@nixpkgs.nixlore.dev>
References: <150970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150970#pullrequestreview-834792064
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://www.qownnotes.org/changelog.html

```
21.12.3

- pasting of HTML as Markdown and dropping of images is now fixed again, and you can select if you want to paste HTML as Markdown or as text file attachment (for #2327)
- opening of text file attachments now also works if note sub-folders are disabled (for #2327)
- added more translation (thank you rawfreeamy, amirkbrpr, marterra, rakekniven)

21.12.2

- in-note searching while renaming a note via its headline is now prevented, to prevent messing up the headline while typing (for #2325)
- you can now paste plain text from the clipboard into the note as text file attachment with Ctrl + Shift + V (for #2327)
- links to attachments with extensions, that are used for notes are now opened externally instead of attempted to being opened as note (that doesn't exist) (for #2327)
- added more translation (thank you mguerra, amirkbrpr, ivonkatran, marcoxbresciani, rawfreeamy)
```

Basic functionality works.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
