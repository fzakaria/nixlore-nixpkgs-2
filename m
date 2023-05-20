From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove pantheon-agent-geoclue2 from default Pantheon installations
Date: Sat, 20 May 2023 13:42:08 +0000
Message-ID: <233023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233023
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[pantheon-agent-geoclue2](https://github.com/elementary/pantheon-agent-geoclue2) is dead.

To drop that in a very very safe way, we want new release of:

- [x] [elementary-default-settings](https://github.com/elementary/default-settings/pull/279/files)
- [x] [switchboard-plug-security-privacy](https://github.com/elementary/switchboard-plug-security-privacy/pull/148/files)

Then we should figure out how to make location services working. Well actually sounds like pantheon-agent-geoclue2 [does not function](https://github.com/elementary/pantheon-agent-geoclue2/issues/41) right now :woman_shrugging: 

### Additional context

- [ ] I probably want to look into how portals will work here...

### Notify maintainers

cc @NixOS/pantheon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233023
