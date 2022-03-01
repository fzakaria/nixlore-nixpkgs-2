From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pantheon updates 2022-02-28
Date: Tue, 01 Mar 2022 02:21:32 +0000
Message-ID: <162293.c1054917027@nixpkgs.nixlore.dev>
In-Reply-To: <162293@nixpkgs.nixlore.dev>
References: <162293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162293#issuecomment-1054917027
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a trivial GitHub actions workflow so you can now view the list of pending Pantheon changes in https://github.com/bobby285271/what-changed#what-changed

### [pantheon.elementary-greeter](https://github.com/elementary/greeter): [6.0.1 → 6.0.2](https://github.com/elementary/greeter/compare/6.0.1...6.0.2)

For now, we only need to make sure the `Add support for Mutter 42` PR does not touch anything related to mutter 3.38

- [x] [`Update README.md (#587)`](https://github.com/elementary/greeter/commit/139ead321b56b7818499c45fb3c9e820d1108027)
- [x] [`Meson: remove positional arguments from i18n.merge_file (#590)`](https://github.com/elementary/greeter/commit/a4b25244058fce794a9f13f6b22a8ff7735ebde9)
- [x] [`Add support for Mutter 42 (#593)`](https://github.com/elementary/greeter/commit/4c5314bd2110cfc9adc99328d74e9c5802fdeaea)
- [x] [`Update mutter-clutter-9.deps (#594)`](https://github.com/elementary/greeter/commit/0d7326d3f10114c619b957efe1fe739dc8fe4102)
- [x] [`Modifying the logged_in variable to be class private to allow access outside of the function it is allocated in (#598)`](https://github.com/elementary/greeter/commit/cbcfebc58429eeaba89b699b3fcdffdd512a4e04)
- [x] [`Release 6.0.2 (#599)`](https://github.com/elementary/greeter/commit/2f83a9f86f1861fa91959b5fa27138880a7ef8b5) Tagged: `6.0.2`

---

A few files that need to check:

- [x] vapi/libmutter.vapi
- [x] vapi/mutter-clutter.vapi
- [x] vapi/mutter-cogl-6.vapi
