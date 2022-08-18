From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlit: 1.2.0 -> 1.11.1
Date: Thu, 18 Aug 2022 21:12:43 +0000
Message-ID: <185326.c1219969231@nixpkgs.nixlore.dev>
In-Reply-To: <185326@nixpkgs.nixlore.dev>
References: <185326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185326#issuecomment-1219969231
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 185326` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- streamlit

There is a warning when running the binary, but it doesn't seem a problem:

Output
```
$ ./results/streamlit/bin/streamlit hello
/nix/store/zyd4nljkwx6y921z34i704hk8x4ksisf-python3.10-watchdog-2.1.9/lib/python3.10/site-packages/watchdog/observers/__init__.py:71: UserWarning: Failed to import fsevents. Fall back to kqueue
  warnings.warn("Failed to import fsevents. Fall back to kqueue")

  👋 Welcome to Streamlit!

  If you're one of our development partners or you're interested in getting
  personal technical support or Streamlit updates, please enter your email
  address below. Otherwise, you may leave the field blank.

  Email:

  Privacy Policy:
  As an open source project, we collect usage statistics. We cannot see and do
  not store information contained in Streamlit apps. You can find out more by
  reading our privacy policy at: https://streamlit.io/privacy-policy

  If you'd like to opt out of usage statistics, add the following to
  ~/.streamlit/config.toml, creating that file if necessary:

    [browser]
    gatherUsageStats = false


  Welcome to Streamlit. Check out our demo in your browser.

  Local URL: http://localhost:8501
  Network URL: http://192.168.0.10:8501

  Ready to create your own Python apps super quickly?
  Head over to https://docs.streamlit.io

  May you create awesome apps!
```
