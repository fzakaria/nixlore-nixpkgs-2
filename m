From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-actions executable updated itself
Date: Thu, 23 Feb 2023 09:15:43 +0000
Message-ID: <187009.c1441421355@nixpkgs.nixlore.dev>
In-Reply-To: <187009@nixpkgs.nixlore.dev>
References: <187009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187009#issuecomment-1441421355
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are still getting this every time the config changes and the script tries to re-authenticate:

```
unconfigure.sh[2728540]: Config has changed, removing old runner state.
unconfigure.sh[2728540]: The old runner will still appear in the GitHub Actions UI. You have to remove it manually.
configure.sh[2728547]: Configuring GitHub Actions Runner
configure.sh[2728578]: --------------------------------------------------------------------------------
configure.sh[2728578]: |        ____ _ _   _   _       _          _        _   _                      |
configure.sh[2728578]: |       / ___(_) |_| | | |_   _| |__      / \   ___| |_(_) ___  _ __  ___      |
configure.sh[2728578]: |      | |  _| | __| |_| | | | | '_ \    / _ \ / __| __| |/ _ \| '_ \/ __|     |
configure.sh[2728578]: |      | |_| | | |_|  _  | |_| | |_) |  / ___ \ (__| |_| | (_) | | | \__ \     |
configure.sh[2728578]: |       \____|_|\__|_| |_|\__,_|_.__/  /_/   \_\___|\__|_|\___/|_| |_|___/     |
configure.sh[2728578]: |                                                                              |
configure.sh[2728578]: |                       Self-hosted runner registration                        |
configure.sh[2728578]: |                                                                              |
configure.sh[2728578]: --------------------------------------------------------------------------------
configure.sh[2728578]: # Authentication
configure.sh[2728578]: Http response code: NotFound from 'POST https://api.github.com/actions/runner-registration' (Request Id: AD52:129AD:34AAA82:3594C4E:63F669>
configure.sh[2728578]: {"message":"Not Found","documentation_url":"https://docs.github.com/rest"}
configure.sh[2728578]: Response status code does not indicate success: 404 (Not Found).
```
