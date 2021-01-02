From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify can't connect to the internet
Date: Sat, 02 Jan 2021 18:48:11 +0000
Message-ID: <108250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108250
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

When launching Spotify, you're stuck in offline mode.

This is what it prints:
```
/nix/store/4rzsppz4691825dq4875xvsk6xjcw5d1-spotify-1.1.46.916.g416cacf1/bin/.spotify-wrapped: /nix/store/ia429zh1fwri3wyq66671i86fqbkhx8q-curl-7.74.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/4rzsppz4691825dq4875xvsk6xjcw5d1-spotify-1.1.46.916.g416cacf1/bin/.spotify-wrapped)
/nix/store/l3ngqlwk5qrczva404kyaxfzls88fkgq-spotify-unwrapped-1.1.46.916.g416cacf1/share/spotify/.spotify-wrapped: /nix/store/ia429zh1fwri3wyq66671i86fqbkhx8q-curl-7.74.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/l3ngqlwk5qrczva404kyaxfzls88fkgq-spotify-unwrapped-1.1.46.916.g416cacf1/share/spotify/.spotify-wrapped)
/nix/store/l3ngqlwk5qrczva404kyaxfzls88fkgq-spotify-unwrapped-1.1.46.916.g416cacf1/share/spotify/.spotify-wrapped: /nix/store/ia429zh1fwri3wyq66671i86fqbkhx8q-curl-7.74.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/l3ngqlwk5qrczva404kyaxfzls88fkgq-spotify-unwrapped-1.1.46.916.g416cacf1/share/spotify/.spotify-wrapped)
/proc/self/exe: /nix/store/ia429zh1fwri3wyq66671i86fqbkhx8q-curl-7.74.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
```
Anyone able to reproduce?

**Additional context**
Add any other context about the problem here.

Tried with state from a working Spotify from a previous Nixpkgs rev and after deleting Spotify's cache & config dirs.

Logging in worked, weirdly.

**Notify maintainers**

@timokau @ma27

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108250
