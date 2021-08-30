From: "oppiliappan" <oppiliappan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lwd` ocaml library, and accompanying packages
Date: Mon, 30 Aug 2021 17:37:43 +0000
Message-ID: <136208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136208
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
`lwd` is a reactive DOM model library for ocaml, similar to what React is at its core. There are several packages that build upon `lwd`, and are part of the source repo itself (they seem to be analogous to existing libraries, but integrate `lwd`):

- `nottui`: renders user interface in the terminal
- `nottui-lwt`: add support for concurrent/asynchronous UI to Nottui 
- `nottui-pretty` is an interactive pretty-printer (based on [Pprint](https://github.com/fpottier/pprint))
- `tyxml-lwd`: is a Js_of_ocaml library for making interactive applications, using Lwd for updating the DOM and [Tyxml](https://github.com/ocsigen/tyxml) for writing typesafe HTML Document.

**Metadata**

* homepage URL: https://github.com/let-def/lwd
* source URL: https://github.com/let-def/lwd
* license: mit
* platforms: gnu/linux, darwin (as far as I know)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136208
