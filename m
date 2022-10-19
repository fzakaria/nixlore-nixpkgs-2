From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docbook to CommonMark Best Practices
Date: Wed, 19 Oct 2022 07:19:29 +0000
Message-ID: <105243.c1283545549@nixpkgs.nixlore.dev>
In-Reply-To: <105243@nixpkgs.nixlore.dev>
References: <105243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105243#issuecomment-1283545549
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah i know. my goal is

> the generated markdown should be pretty and functional on the github blob API

obviously its redundant to have headings like
```md
# [Attribute-Set Functions](#sec-functions-library-attrset)<a id="sec-functions-library-attrset"></a>
```
but this can be solved with a markdown linter

to add a new heading, i write
```md
# Attribute-Set Functions {#sec-functions-library-attrset}
```
and the linter converts that to github-compatible markdown

a linter makes it much easier to refactor code
