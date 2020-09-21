From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Mon, 21 Sep 2020 14:00:46 +0000
Message-ID: <98316.c696133892@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-696133892
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gexiv2` fails its test suite with:

```
builder for '/nix/store/lfvbvb1bpky7fcrjj9s5qkmanwld2nwy-gexiv2-0.12.1.drv' failed with exit code 1; last 10 log lines:
  Bail out! ERROR:../test/gexiv2-regression.c:248:test_ggo_xx: assertion failed (error == NULL): Error when getting information for file descriptor: Numerical result out of range (g-io-error-quark, 0)
  --- stderr ---
  **
  ERROR:../test/gexiv2-regression.c:248:test_ggo_xx: assertion failed (error == NULL): Error when getting information for file descriptor: Numerical result out of range (g-io-error-quark, 0)
  -------

```

which I'm guessing is related to glib changes.
