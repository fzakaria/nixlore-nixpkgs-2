From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Fri, 12 Mar 2021 23:56:17 +0000
Message-ID: <108414.c797819673@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#issuecomment-797819673
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a list of all collisions that came up so far (pname -> list of all UUIDs with that pname):

```
bottom-panel => ['Bottom_Panel@rmy.pobox.com', 'bottom-panel@sharats.me']
alternative-status-menu => ['alternative-status-menu@gnome-shell-extensions.gcampax.github.com', 'alternative-status-menu@sam.sambull.org']
applications-menu => ['apps-menu@gnome-shell-extensions.gcampax.github.com', 'Applications_Menu@rmy.pobox.com']
static-workspaces => ['Static_Workspaces@rmy.pobox.com', 'static-workspaces@gnome-shell-extensions.gcampax.github.com']
workspace-indicator => ['workspace-indicator@gnome-shell-extensions.gcampax.github.com', 'horizontal-workspace-indicator@tty2.io']
window-list => ['windowlist@o2net.cl', 'window-list@gnome-shell-extensions.gcampax.github.com']
islamic-datetime-functions => ['islamic-datetime@sabily.org', 'islamic-datetime@hatem.masmoudi.org']
remove-panel-app-menu => ['RemovePanelAppMenu@evotex.ch', 'RemovePanelAppMenu']
jump-lists => ['jump-lists@gnome-shell-extensions.zeitgeist-project.com', 'jump-lists@thoughtmonster.github.com']
lock-keys => ['lockkeys@vaina.lt', 'lockkeys@fawtytoo']
quicklaunch => ['QuickLaunch@github.com', 'QuickLaunch@webmastak.github.com']
connection-manager => ['connectionmanager@ciancio.net', 'connectionmanager2@ciancio.net']
extend-left-box => ['extend-left-box@linuxdeepin.com', 'extend-left-box2@linuxdeepin.com', 'extend-left-box@bondhu.paul.gmail.com']
status-title-bar => ['StatusTitleBar@devpower.org', 'StatusTitleBarAndDropdown@devpower.org']
show-desktop-button => ['show-desktop@l300lvl.tk', 'show-desktop-button@amivaleo']
recent-items => ['RecentItems@bananenfisch.net', 'Recents@leonardo.bartoli.gmail.com']
activities-button-text => ['ActivitiesButtonText@openlimeade.net', 'activities-button-text@nls1729']
hide-dash => ['hide-dash@zacbarton.com', 'hide-dash@xenatt.github.com']
lock-screen => ['lockscreen@sri.ramkrishna.me', 'lock-screen@zardoz']
force-quit => ['force-quit@xtranophilist', 'fq@megh']
system-monitor => ['system-monitor@paradoxxx.zero.gmail.com', 'System_Monitor@bghome.gmail.com']
advanced-settings-in-usermenu => ['advanced-settings-in-usermenu@nuware.ru', 'advanced-settings-in-usermenu@SHS-Schubert.de']
analog-clock => ['Analog_Clock@l300lvl.co.nr', 'AnalogClock@zdyb.tk', 'analog-clock@sharats.me']
hide-clock => ['Hide_Clock@l300lvl.co.nr', 'Hide_Clock@grantmcwilliams.com']
google-search => ['websearch@ciancio.net', 'googlesearch@defcat.tuta.io']
empathy-gwibber-in-usermenu => ['empathy-gwibber-in-usermenu@mushaf.com.bd', 'empathy-gwibber-in-usermenu-3.6']
fuzzy-clock => ['Fuzzy_Clock@dallagi', 'fuzzy-clock@keepawayfromfire.co.uk']
panel-settings => ['panelSettings@eddiefullmetal.gr', 'ryanwhang@126.com']
eye => ['eye@azathoth92.hotmail.it', 'eye@obsidien.github.com']
brightness-control => ['brightness_control@lmedinas.org', 'brightness_control@alexander.org']
steal-my-focus => ['steal-my-focus@kagesenshi.org', 'steal-my-focus@tak0kada.org']
shell-restart-user-menu-entry => ['restart-entry@atomant', 'restart-shell-entry@atomant']
extension-list => ['ext-helper@amanda.darkdna.net', 'extension-list@tu.berry']
quicklists => ['quicklists@damianbasic.gmail.com', 'quicklists@maestroschan.fr']
currency-converter => ['currency-converter@wrowclif.org', 'currencyconverter@david.bonnal.gmail.com']
settingscenter => ['SettingsCenter@xesnet.fr', 'SettingsCenter@vistaus.nl', 'SettingsCenter@lauinger-clan.de']
jenkins-ci-server-indicator => ['jenkins-indicator@philipphoffmann.de', 'jenkins-indicator@dimajolkin.com']
dash-hotkeys => ['unitylike-hotkey@webgyerek.net', 'DashHotkeys@n1861']
applications-overview-tooltip => ['Applications_Overview_Tooltip@Tornado', 'applications-overview-tooltip@RaphaelRochet']
drop-down-terminal => ['drop-down-terminal@gs-extensions.zzrough.org', 'drop-down-terminal@gs-extensions.zhb.org']
apps-on-top => ['AppsOnTop@obsidien.github.com', 'apps-on-top@RaphaelRochet']
stopwatch => ['stopwatch@domen.gamabit.com', 'stopwatch@ben.santalucia.me']
topicons => ['topIcons@adel.gadllah@gmail.com', 'TopIcons@phocean.net']
show-desktop-from-overview => ['ShowDesktopFromOverview@bazonbloch.arcor.de', 'ShowDesktopFromOverview_shell_3.30']
alsa-mixer => ['Alsa-Mixer@so-dicas.info', 'Alsa_Mixer@fasdfasdas.gmail.com']
messaging-menu => ['messagingmenu@screenfreeze.net', 'messagingmenu@lauinger-clan.de']
quit-from-dash => ['quitfromdash@cldx3000.upinthesky.net', 'quitfromdash@egork8n', 'quitfromdash@thoughtmonster.github.com']
notes => ['notes@sam.sambull.org', 'notes@maestroschan.fr']
bumblebee-indicator => ['bumblebee-indicator@gnome-shell-extensions.meden.github.com', 'bumblebee-indicator@gnome-shell-extensions.majcn.github.com']
taskbar => ['TaskBar@zpydr', 'taskbar@ttux.net']
remove-app-menu => ['RemoveAppMenu@rastersoft.com', 'RemoveAppMenu@pemmoura.com', 'RemoveAppMenu@Dragon8oy.com']
text-translator => ['text_translator@awamper.gmail.com', 'text-translator@pitcer.pl']
lunar-calendar => ['lunarcal@ailin.nemui', 'lunarcal@jmchxy']
wanda-the-fish => ['wandathefish@ke.labrie.gmail.com', 'wandathefish@sss.lambdacurry.com']
gnome-shell-open-terminal => ['gnome-shell-open-terminal@hackunix.org', 'gnome-shell-open-terminal@kstange.github.com']
screenshot-window-sizer => ['screenshot-window-sizer@hughsie.github.com', 'screenshot-window-sizer@gnome-shell-extensions.gcampax.github.com']
hide-activities-button => ['Hide_Activities@shay.shayel.org', 'hide-activities-button@gnome-shell-extensions.bookmarkd.xyz']
shutdowntimer => ['ShutdownTimer@neumann', 'shutdown-timer-gnome-shell-extension']
extension-update-notifier => ['Extension_Update_Notifier@adel.gadllah@gmail.com', 'update-extensions@franglais125.gmail.com']
battery-status => ['battery_status@milliburn.github.com', 'battery-status@atareao.es']
battery-percentage => ['battery-percentage@nohales.org', 'battery-percentage@mubaris.github.io']
freon => ['freon@UshakovVasilii_Github.yahoo.com', 'freon@Veske']
scroll-panel => ['gnome-scroll-panel@mreditor.github.com', 'scroll-panel@mreditor.github.com']
optirun => ['gnome-optirun@TCG', 'gnome-optiprime@kalteseele']
display-switcher => ['display-switcher@lucas.diedrich.gmail.com', 'display-switcher@iyadk.com']
services-panel => ['services-panel@bit-else.com', 'services-panel@raul.sakai']
media-keys => ['media-keys@mafflin', 'media-keys-test@haykerman']
esc-to-close-overview-from-applications-list => ['ESC_to_close_overview@daniel.badawi.me', 'ESC_to_close_overview@paperthin.gmail.com']
disable-gestures => ['disable-gestures@mattbell.com.au', 'disable-gestures@hitevision.com.es', 'aisable-gestures@mattbell.com.au']
nepali-calendar => ['nepali-calendar@jwalanta.com', 'nepcal@amitgaru.com.np']
hamster-time-tracker => ['hamster_sufiyan@projecthamster.wordpress.com', 'hamsteri-local-dev@projecthamster.wordpress.com', 'jasuarez@projecthamster.org']
task-icons => ['taskicons@rliang.github.com', 'taskicons@tttom64.github.com']
ip-finder => ['IP-Finder@linxgem33.github.com', 'IP-Finder@linxgem33.com']
timewarrior-indicator => ['timewarrior_indicator@natsakis.com', 'timewarrior-indicator@natsakis.com']
noannoyance => ['noannoyance@sindex.com', 'noannoyance@daase.net']
gnome-global-application-menu => ['gnomeGlobalAppMenu@lestcape', 'GnomeGlobalAppMenu_fix_@lestcape']
transparent-top-bar => ['transparenttopbar@peclu.net', 'transparent-top-bar@zhanghai.me']
auto-ovpn => ['jasonmun@yahoo.com', 'auto-ovpn@yahoo.com']
nordvpn-status => ['nordvpn@quasipedia.com', 'nordvpn_status@jcmartinez.dev']
mpris-indicator-button => ['mprisindicatorbutton@JasonLG1979.github.io', 'mprisindicatorbutton@alexandrupetrini.github.io']
transparent-window => ['transparent-window@pbxqdown.github.com', 'transparentwindows.mdirshad07']
panel-date-format => ['panel-date-format@keiii.github.com', 'panel-date-format@atareao.es']
desktop-icons => ['desktop-icons@csoriano', 'desktop-icons@xtilam']
azan-islamic-prayer-times => ['azan@faissal.bensefia.id', 'azan@hatem.masmoudi.org']
dark-theme-toggle => ['darkthemetoggle@jacob.mischka.me', 'adwaita_papirus_dark-light_toggle@OldKnitterhemd']
desktop-scroller-gnome-332 => ['desktop-scroller@ak-1.github.io', 'desktop-scroller@cyberalex4life.go']
wg-indicator => ['wg-indicator@asterios.member.fsf.org', 'wg-indicator@dpf12110.gmail.com']
apps-to-panel => ['apps-to-panel@leavitals', 'apps-to-panel@aunetx']
panel-indicators => ['panel-indicators@leavitals', 'panel-indicators-testing@akhil']
floating-dock => ['floatingDock@sun.wxg@gmail.com', 'floating-dock@nandoferreira_prof@hotmail.com']
wireguard-indicator => ['wireguard-indicator@gregos.me', 'wireguard-indicator@atareao.es']
custom-menu => ['custom_menu@divanni.me', 'custom_menu@adv']
big-sur-status-area => ['bigSur-StatusArea@korpsvart', 'BigSurStatusArea@korpsvart']
```

I discussed this with @maralorn and we came to the following conclusion:

- The UUIDs are a horrible mess, we don't want that as our primary identifiers
- All extensions use their human readable name by default.
- When a collision occurs, all packages get their name appended with their `pk`, which makes them unique. The old name gets an alias towards the first one.
- That alias can easily be overridden in an overlay. Maybe we will already use that for maintenance purposes (I think there are circumstances in which it is fine to swap out user's extensions). This as topic for a later day though.
- An alternative is to have all extensions with the ID and always create an alias to the first one with a specific name. maralorn was against it because it would effectively duplicate the items in the list for nothing.
