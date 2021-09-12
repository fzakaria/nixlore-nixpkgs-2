From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spot: 0.1.14 -> 0.2.0
Date: Sun, 12 Sep 2021 06:16:19 +0000
Message-ID: <137435.c917565463@nixpkgs.nixlore.dev>
In-Reply-To: <137435@nixpkgs.nixlore.dev>
References: <137435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137435#issuecomment-917565463
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error[E0658]: use of unstable library feature 'map_into_keys_values'
   --> src/app/state/selection_state.rs:102:45
    |
102 |         std::mem::take(self).selected_songs.into_values().collect()
    |                                             ^^^^^^^^^^^
    |
    = note: see issue #75294 <https://github.com/rust-lang/rust/issues/75294> for more information
```
I'll see if that unstable library feature can be allowlisted.
