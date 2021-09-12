From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spot: 0.1.14 -> 0.2.0
Date: Sun, 12 Sep 2021 18:11:07 +0000
Message-ID: <137435.c917683708@nixpkgs.nixlore.dev>
In-Reply-To: <137435@nixpkgs.nixlore.dev>
References: <137435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137435#issuecomment-917683708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg fails to build this update.
```
error[E0658]: use of unstable library feature 'map_into_keys_values'
   --> src/app/state/selection_state.rs:102:45
    |
102 |         std::mem::take(self).selected_songs.into_values().collect()
    |                                             ^^^^^^^^^^^
    |
    = note: see issue #75294 <https://github.com/rust-lang/rust/issues/75294> for more information
error: aborting due to previous error
For more information about this error, try `rustc --explain E0658`.
error: could not compile `spot`
```
